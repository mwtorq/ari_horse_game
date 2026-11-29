import SceneKit
import UIKit

/// Soft HT SoftBitGuardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitGuardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKFBlooms(on: root)
        addFKFStems(on: root)
        addFKFLeaves(on: root)
        addFKFBees(on: root)
        addFKFDew(on: root)
        addFKFGrass(on: root)
        addFKFButterfly(on: root)
        addFKFStone(on: root)
        addFKFSoil(on: root)
        addFKFCloth(on: root)
        addFKFBase(on: root)
        addFKFShadow(on: root)
        polishSoftBitGuardBarnMossCrestMaterials(on: root)
    }

    private static func addFKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitGuardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKFStems(on root: SCNNode) {
        if root.childNode(withName: "htFKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitGuardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitGuardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKFBees(on root: SCNNode) {
        if root.childNode(withName: "htFKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitGuardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKFDew(on root: SCNNode) {
        if root.childNode(withName: "htFKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitGuardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitGuardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitGuardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKFStone(on root: SCNNode) {
        if root.childNode(withName: "htFKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitGuardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitGuardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitGuardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKFBase(on root: SCNNode) {
        if root.childNode(withName: "htFKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitGuardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitGuardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitGuardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
