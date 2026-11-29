import SceneKit
import UIKit

/// Soft HT SoftClayPoulticeHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClayPoulticeHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDVBlooms(on: root)
        addFDVStems(on: root)
        addFDVLeaves(on: root)
        addFDVBees(on: root)
        addFDVDew(on: root)
        addFDVGrass(on: root)
        addFDVButterfly(on: root)
        addFDVStone(on: root)
        addFDVSoil(on: root)
        addFDVCloth(on: root)
        addFDVBase(on: root)
        addFDVShadow(on: root)
        polishSoftClayPoulticeHoofMossCrestMaterials(on: root)
    }

    private static func addFDVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softClayPoulticeHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDVStems(on root: SCNNode) {
        if root.childNode(withName: "htFDVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softClayPoulticeHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softClayPoulticeHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDVBees(on root: SCNNode) {
        if root.childNode(withName: "htFDVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softClayPoulticeHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDVDew(on root: SCNNode) {
        if root.childNode(withName: "htFDVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softClayPoulticeHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softClayPoulticeHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softClayPoulticeHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDVStone(on root: SCNNode) {
        if root.childNode(withName: "htFDVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softClayPoulticeHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClayPoulticeHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClayPoulticeHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDVBase(on root: SCNNode) {
        if root.childNode(withName: "htFDVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClayPoulticeHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClayPoulticeHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClayPoulticeHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
