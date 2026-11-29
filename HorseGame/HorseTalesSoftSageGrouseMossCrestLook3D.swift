import SceneKit
import UIKit

/// Soft HT SoftSageGrouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSageGrouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBNPBlooms(on: root)
        addBNPStems(on: root)
        addBNPLeaves(on: root)
        addBNPBees(on: root)
        addBNPDew(on: root)
        addBNPGrass(on: root)
        addBNPButterfly(on: root)
        addBNPStone(on: root)
        addBNPSoil(on: root)
        addBNPCloth(on: root)
        addBNPBase(on: root)
        addBNPShadow(on: root)
        polishSoftSageGrouseMossCrestMaterials(on: root)
    }

    private static func addBNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSageGrouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNPStems(on root: SCNNode) {
        if root.childNode(withName: "htBNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSageGrouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSageGrouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBNPBees(on root: SCNNode) {
        if root.childNode(withName: "htBNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSageGrouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNPDew(on root: SCNNode) {
        if root.childNode(withName: "htBNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSageGrouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSageGrouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSageGrouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBNPStone(on root: SCNNode) {
        if root.childNode(withName: "htBNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSageGrouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSageGrouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSageGrouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNPBase(on root: SCNNode) {
        if root.childNode(withName: "htBNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSageGrouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBNPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSageGrouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSageGrouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
