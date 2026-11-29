import SceneKit
import UIKit

/// Soft HT SoftGateWheelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateWheelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXVBlooms(on: root)
        addFXVStems(on: root)
        addFXVLeaves(on: root)
        addFXVBees(on: root)
        addFXVDew(on: root)
        addFXVGrass(on: root)
        addFXVButterfly(on: root)
        addFXVStone(on: root)
        addFXVSoil(on: root)
        addFXVCloth(on: root)
        addFXVBase(on: root)
        addFXVShadow(on: root)
        polishSoftGateWheelBarnMossCrestMaterials(on: root)
    }

    private static func addFXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateWheelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXVStems(on root: SCNNode) {
        if root.childNode(withName: "htFXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateWheelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateWheelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXVBees(on root: SCNNode) {
        if root.childNode(withName: "htFXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateWheelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXVDew(on root: SCNNode) {
        if root.childNode(withName: "htFXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateWheelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateWheelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateWheelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXVStone(on root: SCNNode) {
        if root.childNode(withName: "htFXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateWheelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateWheelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateWheelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXVBase(on root: SCNNode) {
        if root.childNode(withName: "htFXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateWheelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGateWheelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateWheelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
