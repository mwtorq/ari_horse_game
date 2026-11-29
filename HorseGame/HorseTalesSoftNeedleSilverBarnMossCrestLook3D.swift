import SceneKit
import UIKit

/// Soft HT SoftNeedleSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCFBlooms(on: root)
        addKCFStems(on: root)
        addKCFLeaves(on: root)
        addKCFBees(on: root)
        addKCFDew(on: root)
        addKCFGrass(on: root)
        addKCFButterfly(on: root)
        addKCFStone(on: root)
        addKCFSoil(on: root)
        addKCFCloth(on: root)
        addKCFBase(on: root)
        addKCFShadow(on: root)
        polishSoftNeedleSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCFStems(on root: SCNNode) {
        if root.childNode(withName: "htKCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCFBees(on root: SCNNode) {
        if root.childNode(withName: "htKCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCFDew(on root: SCNNode) {
        if root.childNode(withName: "htKCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCFStone(on root: SCNNode) {
        if root.childNode(withName: "htKCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCFBase(on root: SCNNode) {
        if root.childNode(withName: "htKCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
