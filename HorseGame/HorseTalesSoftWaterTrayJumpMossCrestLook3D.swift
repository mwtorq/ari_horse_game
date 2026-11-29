import SceneKit
import UIKit

/// Soft HT SoftWaterTrayJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterTrayJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMJBlooms(on: root)
        addFMJStems(on: root)
        addFMJLeaves(on: root)
        addFMJBees(on: root)
        addFMJDew(on: root)
        addFMJGrass(on: root)
        addFMJButterfly(on: root)
        addFMJStone(on: root)
        addFMJSoil(on: root)
        addFMJCloth(on: root)
        addFMJBase(on: root)
        addFMJShadow(on: root)
        polishSoftWaterTrayJumpMossCrestMaterials(on: root)
    }

    private static func addFMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterTrayJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMJStems(on root: SCNNode) {
        if root.childNode(withName: "htFMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterTrayJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterTrayJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMJBees(on root: SCNNode) {
        if root.childNode(withName: "htFMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterTrayJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMJDew(on root: SCNNode) {
        if root.childNode(withName: "htFMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterTrayJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterTrayJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterTrayJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMJStone(on root: SCNNode) {
        if root.childNode(withName: "htFMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterTrayJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTrayJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTrayJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMJBase(on root: SCNNode) {
        if root.childNode(withName: "htFMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTrayJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterTrayJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterTrayJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
