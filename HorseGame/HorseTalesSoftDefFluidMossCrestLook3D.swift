import SceneKit
import UIKit

/// Soft HT SoftDefFluidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDefFluidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDVBlooms(on: root)
        addEDVStems(on: root)
        addEDVLeaves(on: root)
        addEDVBees(on: root)
        addEDVDew(on: root)
        addEDVGrass(on: root)
        addEDVButterfly(on: root)
        addEDVStone(on: root)
        addEDVSoil(on: root)
        addEDVCloth(on: root)
        addEDVBase(on: root)
        addEDVShadow(on: root)
        polishSoftDefFluidMossCrestMaterials(on: root)
    }

    private static func addEDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDefFluidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDVStems(on root: SCNNode) {
        if root.childNode(withName: "htEDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDefFluidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDefFluidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDVBees(on root: SCNNode) {
        if root.childNode(withName: "htEDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDefFluidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDVDew(on root: SCNNode) {
        if root.childNode(withName: "htEDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDefFluidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDefFluidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDefFluidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDVStone(on root: SCNNode) {
        if root.childNode(withName: "htEDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDefFluidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDefFluidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDefFluidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDVBase(on root: SCNNode) {
        if root.childNode(withName: "htEDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDefFluidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDefFluidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDefFluidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
