import SceneKit
import UIKit

/// Soft HT SoftFlagHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWZBlooms(on: root)
        addIWZStems(on: root)
        addIWZLeaves(on: root)
        addIWZBees(on: root)
        addIWZDew(on: root)
        addIWZGrass(on: root)
        addIWZButterfly(on: root)
        addIWZStone(on: root)
        addIWZSoil(on: root)
        addIWZCloth(on: root)
        addIWZBase(on: root)
        addIWZShadow(on: root)
        polishSoftFlagHangerMossCrestMaterials(on: root)
    }

    private static func addIWZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWZStems(on root: SCNNode) {
        if root.childNode(withName: "htIWZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWZBees(on root: SCNNode) {
        if root.childNode(withName: "htIWZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWZDew(on root: SCNNode) {
        if root.childNode(withName: "htIWZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWZStone(on root: SCNNode) {
        if root.childNode(withName: "htIWZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWZBase(on root: SCNNode) {
        if root.childNode(withName: "htIWZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
