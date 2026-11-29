import SceneKit
import UIKit

/// Soft HT SoftRavenNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRavenNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIRBlooms(on: root)
        addBIRStems(on: root)
        addBIRLeaves(on: root)
        addBIRBees(on: root)
        addBIRDew(on: root)
        addBIRGrass(on: root)
        addBIRButterfly(on: root)
        addBIRStone(on: root)
        addBIRSoil(on: root)
        addBIRCloth(on: root)
        addBIRBase(on: root)
        addBIRShadow(on: root)
        polishSoftRavenNestMossCrestMaterials(on: root)
    }

    private static func addBIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softRavenNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIRStems(on root: SCNNode) {
        if root.childNode(withName: "htBIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softRavenNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softRavenNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIRBees(on root: SCNNode) {
        if root.childNode(withName: "htBIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softRavenNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIRDew(on root: SCNNode) {
        if root.childNode(withName: "htBIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softRavenNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softRavenNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softRavenNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIRStone(on root: SCNNode) {
        if root.childNode(withName: "htBIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softRavenNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRavenNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRavenNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIRBase(on root: SCNNode) {
        if root.childNode(withName: "htBIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRavenNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softRavenNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRavenNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
