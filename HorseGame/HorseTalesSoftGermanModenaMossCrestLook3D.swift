import SceneKit
import UIKit

/// Soft HT SoftGermanModenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGermanModenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQRBlooms(on: root)
        addBQRStems(on: root)
        addBQRLeaves(on: root)
        addBQRBees(on: root)
        addBQRDew(on: root)
        addBQRGrass(on: root)
        addBQRButterfly(on: root)
        addBQRStone(on: root)
        addBQRSoil(on: root)
        addBQRCloth(on: root)
        addBQRBase(on: root)
        addBQRShadow(on: root)
        polishSoftGermanModenaMossCrestMaterials(on: root)
    }

    private static func addBQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGermanModenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQRStems(on root: SCNNode) {
        if root.childNode(withName: "htBQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGermanModenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGermanModenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQRBees(on root: SCNNode) {
        if root.childNode(withName: "htBQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGermanModenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQRDew(on root: SCNNode) {
        if root.childNode(withName: "htBQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGermanModenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGermanModenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGermanModenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQRStone(on root: SCNNode) {
        if root.childNode(withName: "htBQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGermanModenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanModenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanModenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQRBase(on root: SCNNode) {
        if root.childNode(withName: "htBQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanModenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGermanModenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGermanModenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
