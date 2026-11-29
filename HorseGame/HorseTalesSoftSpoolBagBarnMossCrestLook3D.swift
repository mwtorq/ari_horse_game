import SceneKit
import UIKit

/// Soft HT SoftSpoolBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBFBlooms(on: root)
        addKBFStems(on: root)
        addKBFLeaves(on: root)
        addKBFBees(on: root)
        addKBFDew(on: root)
        addKBFGrass(on: root)
        addKBFButterfly(on: root)
        addKBFStone(on: root)
        addKBFSoil(on: root)
        addKBFCloth(on: root)
        addKBFBase(on: root)
        addKBFShadow(on: root)
        polishSoftSpoolBagBarnMossCrestMaterials(on: root)
    }

    private static func addKBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBFStems(on root: SCNNode) {
        if root.childNode(withName: "htKBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBFBees(on root: SCNNode) {
        if root.childNode(withName: "htKBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBFDew(on root: SCNNode) {
        if root.childNode(withName: "htKBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBFStone(on root: SCNNode) {
        if root.childNode(withName: "htKBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBFBase(on root: SCNNode) {
        if root.childNode(withName: "htKBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
