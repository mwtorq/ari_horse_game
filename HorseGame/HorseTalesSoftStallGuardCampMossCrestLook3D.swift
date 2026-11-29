import SceneKit
import UIKit

/// Soft HT SoftStallGuardCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallGuardCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVRBlooms(on: root)
        addFVRStems(on: root)
        addFVRLeaves(on: root)
        addFVRBees(on: root)
        addFVRDew(on: root)
        addFVRGrass(on: root)
        addFVRButterfly(on: root)
        addFVRStone(on: root)
        addFVRSoil(on: root)
        addFVRCloth(on: root)
        addFVRBase(on: root)
        addFVRShadow(on: root)
        polishSoftStallGuardCampMossCrestMaterials(on: root)
    }

    private static func addFVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallGuardCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVRStems(on root: SCNNode) {
        if root.childNode(withName: "htFVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallGuardCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallGuardCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVRBees(on root: SCNNode) {
        if root.childNode(withName: "htFVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallGuardCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVRDew(on root: SCNNode) {
        if root.childNode(withName: "htFVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallGuardCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallGuardCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallGuardCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVRStone(on root: SCNNode) {
        if root.childNode(withName: "htFVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallGuardCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallGuardCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallGuardCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVRBase(on root: SCNNode) {
        if root.childNode(withName: "htFVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallGuardCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallGuardCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallGuardCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
