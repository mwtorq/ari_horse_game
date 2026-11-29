import SceneKit
import UIKit

/// Soft HT SoftPeatMossRockCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeatMossRockCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVguBlooms(on: root)
        addVguStems(on: root)
        addVguLeaves(on: root)
        addVguBees(on: root)
        addVguDew(on: root)
        addVguGrass(on: root)
        addVguButterfly(on: root)
        addVguStone(on: root)
        addVguSoil(on: root)
        addVguCloth(on: root)
        addVguBase(on: root)
        addVguShadow(on: root)
        polishSoftPeatMossRockCrestMaterials(on: root)
    }

    private static func addVguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeatMossRockCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVguStems(on root: SCNNode) {
        if root.childNode(withName: "htVguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeatMossRockCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeatMossRockCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVguBees(on root: SCNNode) {
        if root.childNode(withName: "htVguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeatMossRockCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVguDew(on root: SCNNode) {
        if root.childNode(withName: "htVguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeatMossRockCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVguGrass(on root: SCNNode) {
        if root.childNode(withName: "htVguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeatMossRockCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeatMossRockCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVguStone(on root: SCNNode) {
        if root.childNode(withName: "htVguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeatMossRockCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVguSoil(on root: SCNNode) {
        if root.childNode(withName: "htVguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeatMossRockCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVguCloth(on root: SCNNode) {
        if root.childNode(withName: "htVguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeatMossRockCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVguBase(on root: SCNNode) {
        if root.childNode(withName: "htVguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeatMossRockCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVguShadow(on root: SCNNode) {
        if root.childNode(withName: "htVguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVguShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeatMossRockCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeatMossRockCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
