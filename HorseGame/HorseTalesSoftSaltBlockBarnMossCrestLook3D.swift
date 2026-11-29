import SceneKit
import UIKit

/// Soft HT SoftSaltBlockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaltBlockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPWBlooms(on: root)
        addFPWStems(on: root)
        addFPWLeaves(on: root)
        addFPWBees(on: root)
        addFPWDew(on: root)
        addFPWGrass(on: root)
        addFPWButterfly(on: root)
        addFPWStone(on: root)
        addFPWSoil(on: root)
        addFPWCloth(on: root)
        addFPWBase(on: root)
        addFPWShadow(on: root)
        polishSoftSaltBlockBarnMossCrestMaterials(on: root)
    }

    private static func addFPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaltBlockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPWStems(on root: SCNNode) {
        if root.childNode(withName: "htFPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaltBlockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaltBlockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPWBees(on root: SCNNode) {
        if root.childNode(withName: "htFPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaltBlockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPWDew(on root: SCNNode) {
        if root.childNode(withName: "htFPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaltBlockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaltBlockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaltBlockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPWStone(on root: SCNNode) {
        if root.childNode(withName: "htFPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaltBlockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltBlockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltBlockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPWBase(on root: SCNNode) {
        if root.childNode(withName: "htFPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltBlockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaltBlockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaltBlockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
