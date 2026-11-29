import SceneKit
import UIKit

/// Soft HT SoftMarshMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbaBlooms(on: root)
        addMbaStems(on: root)
        addMbaLeaves(on: root)
        addMbaBees(on: root)
        addMbaDew(on: root)
        addMbaGrass(on: root)
        addMbaButterfly(on: root)
        addMbaStone(on: root)
        addMbaSoil(on: root)
        addMbaCloth(on: root)
        addMbaBase(on: root)
        addMbaShadow(on: root)
        polishSoftMarshMossCrestMaterials(on: root)
    }

    private static func addMbaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbaStems(on root: SCNNode) {
        if root.childNode(withName: "htMbaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbaBees(on root: SCNNode) {
        if root.childNode(withName: "htMbaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbaDew(on root: SCNNode) {
        if root.childNode(withName: "htMbaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbaStone(on root: SCNNode) {
        if root.childNode(withName: "htMbaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbaBase(on root: SCNNode) {
        if root.childNode(withName: "htMbaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
