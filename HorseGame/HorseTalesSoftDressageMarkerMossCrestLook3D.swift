import SceneKit
import UIKit

/// Soft HT SoftDressageMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMOBlooms(on: root)
        addFMOStems(on: root)
        addFMOLeaves(on: root)
        addFMOBees(on: root)
        addFMODew(on: root)
        addFMOGrass(on: root)
        addFMOButterfly(on: root)
        addFMOStone(on: root)
        addFMOSoil(on: root)
        addFMOCloth(on: root)
        addFMOBase(on: root)
        addFMOShadow(on: root)
        polishSoftDressageMarkerMossCrestMaterials(on: root)
    }

    private static func addFMOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMOStems(on root: SCNNode) {
        if root.childNode(withName: "htFMOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMOBees(on root: SCNNode) {
        if root.childNode(withName: "htFMOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMODew(on root: SCNNode) {
        if root.childNode(withName: "htFMODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMOStone(on root: SCNNode) {
        if root.childNode(withName: "htFMOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMOBase(on root: SCNNode) {
        if root.childNode(withName: "htFMOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
