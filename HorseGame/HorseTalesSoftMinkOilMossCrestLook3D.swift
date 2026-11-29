import SceneKit
import UIKit

/// Soft HT SoftMinkOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMinkOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFPBlooms(on: root)
        addBFPStems(on: root)
        addBFPLeaves(on: root)
        addBFPBees(on: root)
        addBFPDew(on: root)
        addBFPGrass(on: root)
        addBFPButterfly(on: root)
        addBFPStone(on: root)
        addBFPSoil(on: root)
        addBFPCloth(on: root)
        addBFPBase(on: root)
        addBFPShadow(on: root)
        polishSoftMinkOilMossCrestMaterials(on: root)
    }

    private static func addBFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMinkOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFPStems(on root: SCNNode) {
        if root.childNode(withName: "htBFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMinkOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMinkOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFPBees(on root: SCNNode) {
        if root.childNode(withName: "htBFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMinkOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFPDew(on root: SCNNode) {
        if root.childNode(withName: "htBFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMinkOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMinkOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMinkOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFPStone(on root: SCNNode) {
        if root.childNode(withName: "htBFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMinkOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMinkOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMinkOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFPBase(on root: SCNNode) {
        if root.childNode(withName: "htBFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMinkOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMinkOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMinkOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
