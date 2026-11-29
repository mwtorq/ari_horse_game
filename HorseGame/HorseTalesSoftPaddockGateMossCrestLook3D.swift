import SceneKit
import UIKit

/// Soft HT SoftPaddockGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddockGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATHBlooms(on: root)
        addATHStems(on: root)
        addATHLeaves(on: root)
        addATHBees(on: root)
        addATHDew(on: root)
        addATHGrass(on: root)
        addATHButterfly(on: root)
        addATHStone(on: root)
        addATHSoil(on: root)
        addATHCloth(on: root)
        addATHBase(on: root)
        addATHShadow(on: root)
        polishSoftPaddockGateMossCrestMaterials(on: root)
    }

    private static func addATHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddockGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATHStems(on root: SCNNode) {
        if root.childNode(withName: "htATHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddockGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddockGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATHBees(on root: SCNNode) {
        if root.childNode(withName: "htATHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddockGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATHDew(on root: SCNNode) {
        if root.childNode(withName: "htATHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddockGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATHGrass(on root: SCNNode) {
        if root.childNode(withName: "htATHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddockGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddockGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATHStone(on root: SCNNode) {
        if root.childNode(withName: "htATHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddockGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATHSoil(on root: SCNNode) {
        if root.childNode(withName: "htATHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATHCloth(on root: SCNNode) {
        if root.childNode(withName: "htATHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATHBase(on root: SCNNode) {
        if root.childNode(withName: "htATHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATHShadow(on root: SCNNode) {
        if root.childNode(withName: "htATHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATHShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPaddockGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddockGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
