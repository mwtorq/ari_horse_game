import SceneKit
import UIKit

/// Soft HT SoftTrackBandageHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrackBandageHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBNBlooms(on: root)
        addFBNStems(on: root)
        addFBNLeaves(on: root)
        addFBNBees(on: root)
        addFBNDew(on: root)
        addFBNGrass(on: root)
        addFBNButterfly(on: root)
        addFBNStone(on: root)
        addFBNSoil(on: root)
        addFBNCloth(on: root)
        addFBNBase(on: root)
        addFBNShadow(on: root)
        polishSoftTrackBandageHoofMossCrestMaterials(on: root)
    }

    private static func addFBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrackBandageHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBNStems(on root: SCNNode) {
        if root.childNode(withName: "htFBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrackBandageHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrackBandageHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBNBees(on root: SCNNode) {
        if root.childNode(withName: "htFBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrackBandageHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBNDew(on root: SCNNode) {
        if root.childNode(withName: "htFBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrackBandageHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrackBandageHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrackBandageHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBNStone(on root: SCNNode) {
        if root.childNode(withName: "htFBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrackBandageHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrackBandageHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrackBandageHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBNBase(on root: SCNNode) {
        if root.childNode(withName: "htFBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrackBandageHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrackBandageHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrackBandageHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
