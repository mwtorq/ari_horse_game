import SceneKit
import UIKit

/// Soft HT SoftBabyDiaperHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBabyDiaperHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBHBlooms(on: root)
        addFBHStems(on: root)
        addFBHLeaves(on: root)
        addFBHBees(on: root)
        addFBHDew(on: root)
        addFBHGrass(on: root)
        addFBHButterfly(on: root)
        addFBHStone(on: root)
        addFBHSoil(on: root)
        addFBHCloth(on: root)
        addFBHBase(on: root)
        addFBHShadow(on: root)
        polishSoftBabyDiaperHoofMossCrestMaterials(on: root)
    }

    private static func addFBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBabyDiaperHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBHStems(on root: SCNNode) {
        if root.childNode(withName: "htFBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBabyDiaperHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBabyDiaperHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBHBees(on root: SCNNode) {
        if root.childNode(withName: "htFBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBabyDiaperHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBHDew(on root: SCNNode) {
        if root.childNode(withName: "htFBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBabyDiaperHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBabyDiaperHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBabyDiaperHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBHStone(on root: SCNNode) {
        if root.childNode(withName: "htFBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBabyDiaperHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBabyDiaperHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBabyDiaperHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBHBase(on root: SCNNode) {
        if root.childNode(withName: "htFBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBabyDiaperHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBabyDiaperHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBabyDiaperHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
