import SceneKit
import UIKit

/// Soft HT SoftSpurTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBWBlooms(on: root)
        addIBWStems(on: root)
        addIBWLeaves(on: root)
        addIBWBees(on: root)
        addIBWDew(on: root)
        addIBWGrass(on: root)
        addIBWButterfly(on: root)
        addIBWStone(on: root)
        addIBWSoil(on: root)
        addIBWCloth(on: root)
        addIBWBase(on: root)
        addIBWShadow(on: root)
        polishSoftSpurTagBarnMossCrestMaterials(on: root)
    }

    private static func addIBWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBWStems(on root: SCNNode) {
        if root.childNode(withName: "htIBWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBWBees(on root: SCNNode) {
        if root.childNode(withName: "htIBWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBWDew(on root: SCNNode) {
        if root.childNode(withName: "htIBWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBWStone(on root: SCNNode) {
        if root.childNode(withName: "htIBWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBWBase(on root: SCNNode) {
        if root.childNode(withName: "htIBWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSpurTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
