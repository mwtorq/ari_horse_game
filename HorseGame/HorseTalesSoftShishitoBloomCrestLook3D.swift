import SceneKit
import UIKit

/// Soft HT SoftShishitoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShishitoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKmmBlooms(on: root)
        addKmmStems(on: root)
        addKmmLeaves(on: root)
        addKmmBees(on: root)
        addKmmDew(on: root)
        addKmmGrass(on: root)
        addKmmButterfly(on: root)
        addKmmStone(on: root)
        addKmmSoil(on: root)
        addKmmCloth(on: root)
        addKmmBase(on: root)
        addKmmShadow(on: root)
        polishSoftShishitoBloomCrestMaterials(on: root)
    }

    private static func addKmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShishitoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmmStems(on root: SCNNode) {
        if root.childNode(withName: "htKmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShishitoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShishitoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKmmBees(on root: SCNNode) {
        if root.childNode(withName: "htKmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShishitoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmmDew(on root: SCNNode) {
        if root.childNode(withName: "htKmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShishitoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htKmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShishitoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShishitoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKmmStone(on root: SCNNode) {
        if root.childNode(withName: "htKmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShishitoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htKmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htKmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmmBase(on root: SCNNode) {
        if root.childNode(withName: "htKmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htKmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKmmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShishitoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
