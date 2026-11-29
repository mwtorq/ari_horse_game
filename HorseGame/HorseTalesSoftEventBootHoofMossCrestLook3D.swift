import SceneKit
import UIKit

/// Soft HT SoftEventBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEventBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCOBlooms(on: root)
        addFCOStems(on: root)
        addFCOLeaves(on: root)
        addFCOBees(on: root)
        addFCODew(on: root)
        addFCOGrass(on: root)
        addFCOButterfly(on: root)
        addFCOStone(on: root)
        addFCOSoil(on: root)
        addFCOCloth(on: root)
        addFCOBase(on: root)
        addFCOShadow(on: root)
        polishSoftEventBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEventBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCOStems(on root: SCNNode) {
        if root.childNode(withName: "htFCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEventBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEventBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCOBees(on root: SCNNode) {
        if root.childNode(withName: "htFCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEventBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCODew(on root: SCNNode) {
        if root.childNode(withName: "htFCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEventBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEventBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEventBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCOStone(on root: SCNNode) {
        if root.childNode(withName: "htFCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEventBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEventBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEventBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCOBase(on root: SCNNode) {
        if root.childNode(withName: "htFCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEventBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEventBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEventBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
