import SceneKit
import UIKit

/// Soft HT SoftLobelia accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLobeliaLook3D {

    static func applyAll(on root: SCNNode) {
        addLobBlooms(on: root)
        addLobStems(on: root)
        addLobLeaves(on: root)
        addLobBees(on: root)
        addLobDew(on: root)
        addLobGrass(on: root)
        addLobButterfly(on: root)
        addLobStone(on: root)
        addLobSoil(on: root)
        addLobCloth(on: root)
        addLobBase(on: root)
        addLobShadow(on: root)
        polishSoftLobeliaMaterials(on: root)
    }

    private static func addLobBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLobBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLobeliaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLobStems(on root: SCNNode) {
        if root.childNode(withName: "htLobStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLobeliaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLobLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLobLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLobeliaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLobBees(on root: SCNNode) {
        if root.childNode(withName: "htLobBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLobeliaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLobDew(on root: SCNNode) {
        if root.childNode(withName: "htLobDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLobeliaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLobGrass(on root: SCNNode) {
        if root.childNode(withName: "htLobGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLobeliaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLobButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLobButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLobeliaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLobStone(on root: SCNNode) {
        if root.childNode(withName: "htLobStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLobeliaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLobSoil(on root: SCNNode) {
        if root.childNode(withName: "htLobSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLobCloth(on root: SCNNode) {
        if root.childNode(withName: "htLobCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLobBase(on root: SCNNode) {
        if root.childNode(withName: "htLobBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLobShadow(on root: SCNNode) {
        if root.childNode(withName: "htLobShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLobShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLobeliaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLobeliaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
