import SceneKit
import UIKit

/// Soft HT SoftPassageMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPassageMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOVBlooms(on: root)
        addFOVStems(on: root)
        addFOVLeaves(on: root)
        addFOVBees(on: root)
        addFOVDew(on: root)
        addFOVGrass(on: root)
        addFOVButterfly(on: root)
        addFOVStone(on: root)
        addFOVSoil(on: root)
        addFOVCloth(on: root)
        addFOVBase(on: root)
        addFOVShadow(on: root)
        polishSoftPassageMarkerMossCrestMaterials(on: root)
    }

    private static func addFOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPassageMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOVStems(on root: SCNNode) {
        if root.childNode(withName: "htFOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPassageMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPassageMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOVBees(on root: SCNNode) {
        if root.childNode(withName: "htFOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPassageMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOVDew(on root: SCNNode) {
        if root.childNode(withName: "htFOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPassageMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPassageMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPassageMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOVStone(on root: SCNNode) {
        if root.childNode(withName: "htFOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPassageMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPassageMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPassageMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOVBase(on root: SCNNode) {
        if root.childNode(withName: "htFOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPassageMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPassageMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPassageMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
