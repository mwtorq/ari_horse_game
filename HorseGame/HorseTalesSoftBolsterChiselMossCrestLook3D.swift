import SceneKit
import UIKit

/// Soft HT SoftBolsterChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBolsterChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBVBlooms(on: root)
        addDBVStems(on: root)
        addDBVLeaves(on: root)
        addDBVBees(on: root)
        addDBVDew(on: root)
        addDBVGrass(on: root)
        addDBVButterfly(on: root)
        addDBVStone(on: root)
        addDBVSoil(on: root)
        addDBVCloth(on: root)
        addDBVBase(on: root)
        addDBVShadow(on: root)
        polishSoftBolsterChiselMossCrestMaterials(on: root)
    }

    private static func addDBVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBolsterChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBVStems(on root: SCNNode) {
        if root.childNode(withName: "htDBVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBolsterChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBolsterChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBVBees(on root: SCNNode) {
        if root.childNode(withName: "htDBVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBolsterChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBVDew(on root: SCNNode) {
        if root.childNode(withName: "htDBVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBolsterChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBolsterChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBolsterChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBVStone(on root: SCNNode) {
        if root.childNode(withName: "htDBVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBolsterChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBolsterChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBolsterChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBVBase(on root: SCNNode) {
        if root.childNode(withName: "htDBVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBolsterChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBolsterChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBolsterChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
