import SceneKit
import UIKit

/// Soft HT SoftMacBootPlusMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMacBootPlusMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHVBlooms(on: root)
        addCHVStems(on: root)
        addCHVLeaves(on: root)
        addCHVBees(on: root)
        addCHVDew(on: root)
        addCHVGrass(on: root)
        addCHVButterfly(on: root)
        addCHVStone(on: root)
        addCHVSoil(on: root)
        addCHVCloth(on: root)
        addCHVBase(on: root)
        addCHVShadow(on: root)
        polishSoftMacBootPlusMossCrestMaterials(on: root)
    }

    private static func addCHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMacBootPlusMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHVStems(on root: SCNNode) {
        if root.childNode(withName: "htCHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMacBootPlusMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMacBootPlusMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHVBees(on root: SCNNode) {
        if root.childNode(withName: "htCHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMacBootPlusMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHVDew(on root: SCNNode) {
        if root.childNode(withName: "htCHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMacBootPlusMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMacBootPlusMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMacBootPlusMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHVStone(on root: SCNNode) {
        if root.childNode(withName: "htCHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMacBootPlusMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMacBootPlusMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMacBootPlusMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHVBase(on root: SCNNode) {
        if root.childNode(withName: "htCHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMacBootPlusMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMacBootPlusMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMacBootPlusMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
