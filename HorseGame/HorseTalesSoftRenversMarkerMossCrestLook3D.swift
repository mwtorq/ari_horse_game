import SceneKit
import UIKit

/// Soft HT SoftRenversMarkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRenversMarkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPABlooms(on: root)
        addFPAStems(on: root)
        addFPALeaves(on: root)
        addFPABees(on: root)
        addFPADew(on: root)
        addFPAGrass(on: root)
        addFPAButterfly(on: root)
        addFPAStone(on: root)
        addFPASoil(on: root)
        addFPACloth(on: root)
        addFPABase(on: root)
        addFPAShadow(on: root)
        polishSoftRenversMarkerMossCrestMaterials(on: root)
    }

    private static func addFPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRenversMarkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPAStems(on root: SCNNode) {
        if root.childNode(withName: "htFPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRenversMarkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRenversMarkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPABees(on root: SCNNode) {
        if root.childNode(withName: "htFPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRenversMarkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPADew(on root: SCNNode) {
        if root.childNode(withName: "htFPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRenversMarkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRenversMarkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRenversMarkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPAStone(on root: SCNNode) {
        if root.childNode(withName: "htFPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRenversMarkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPASoil(on root: SCNNode) {
        if root.childNode(withName: "htFPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRenversMarkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPACloth(on root: SCNNode) {
        if root.childNode(withName: "htFPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRenversMarkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPABase(on root: SCNNode) {
        if root.childNode(withName: "htFPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRenversMarkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRenversMarkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRenversMarkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
