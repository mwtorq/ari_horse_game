import SceneKit
import UIKit

/// Soft HT SoftFrogSupportPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrogSupportPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCXBlooms(on: root)
        addFCXStems(on: root)
        addFCXLeaves(on: root)
        addFCXBees(on: root)
        addFCXDew(on: root)
        addFCXGrass(on: root)
        addFCXButterfly(on: root)
        addFCXStone(on: root)
        addFCXSoil(on: root)
        addFCXCloth(on: root)
        addFCXBase(on: root)
        addFCXShadow(on: root)
        polishSoftFrogSupportPadMossCrestMaterials(on: root)
    }

    private static func addFCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrogSupportPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCXStems(on root: SCNNode) {
        if root.childNode(withName: "htFCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrogSupportPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrogSupportPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCXBees(on root: SCNNode) {
        if root.childNode(withName: "htFCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrogSupportPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCXDew(on root: SCNNode) {
        if root.childNode(withName: "htFCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrogSupportPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrogSupportPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrogSupportPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCXStone(on root: SCNNode) {
        if root.childNode(withName: "htFCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrogSupportPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrogSupportPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrogSupportPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCXBase(on root: SCNNode) {
        if root.childNode(withName: "htFCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrogSupportPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFrogSupportPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrogSupportPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
