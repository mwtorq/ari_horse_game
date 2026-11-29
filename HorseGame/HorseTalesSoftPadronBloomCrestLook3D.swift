import SceneKit
import UIKit

/// Soft HT SoftPadronBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadronBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJmmBlooms(on: root)
        addJmmStems(on: root)
        addJmmLeaves(on: root)
        addJmmBees(on: root)
        addJmmDew(on: root)
        addJmmGrass(on: root)
        addJmmButterfly(on: root)
        addJmmStone(on: root)
        addJmmSoil(on: root)
        addJmmCloth(on: root)
        addJmmBase(on: root)
        addJmmShadow(on: root)
        polishSoftPadronBloomCrestMaterials(on: root)
    }

    private static func addJmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadronBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmmStems(on root: SCNNode) {
        if root.childNode(withName: "htJmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadronBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadronBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJmmBees(on root: SCNNode) {
        if root.childNode(withName: "htJmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadronBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmmDew(on root: SCNNode) {
        if root.childNode(withName: "htJmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadronBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htJmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadronBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadronBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmmStone(on root: SCNNode) {
        if root.childNode(withName: "htJmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadronBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htJmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadronBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htJmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadronBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmmBase(on root: SCNNode) {
        if root.childNode(withName: "htJmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadronBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htJmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPadronBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadronBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
