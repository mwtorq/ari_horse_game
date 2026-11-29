import SceneKit
import UIKit

/// Soft HT SoftFenceInsulatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceInsulatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXLBlooms(on: root)
        addFXLStems(on: root)
        addFXLLeaves(on: root)
        addFXLBees(on: root)
        addFXLDew(on: root)
        addFXLGrass(on: root)
        addFXLButterfly(on: root)
        addFXLStone(on: root)
        addFXLSoil(on: root)
        addFXLCloth(on: root)
        addFXLBase(on: root)
        addFXLShadow(on: root)
        polishSoftFenceInsulatorMossCrestMaterials(on: root)
    }

    private static func addFXLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceInsulatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXLStems(on root: SCNNode) {
        if root.childNode(withName: "htFXLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceInsulatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceInsulatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXLBees(on root: SCNNode) {
        if root.childNode(withName: "htFXLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceInsulatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXLDew(on root: SCNNode) {
        if root.childNode(withName: "htFXLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceInsulatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXLGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceInsulatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceInsulatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXLStone(on root: SCNNode) {
        if root.childNode(withName: "htFXLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceInsulatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXLSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceInsulatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXLCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceInsulatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXLBase(on root: SCNNode) {
        if root.childNode(withName: "htFXLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceInsulatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXLShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceInsulatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceInsulatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
