import SceneKit
import UIKit

/// Soft HT SoftBarnacleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnacleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDejBlooms(on: root)
        addDejStems(on: root)
        addDejLeaves(on: root)
        addDejBees(on: root)
        addDejDew(on: root)
        addDejGrass(on: root)
        addDejButterfly(on: root)
        addDejStone(on: root)
        addDejSoil(on: root)
        addDejCloth(on: root)
        addDejBase(on: root)
        addDejShadow(on: root)
        polishSoftBarnacleMossCrestMaterials(on: root)
    }

    private static func addDejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnacleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDejStems(on root: SCNNode) {
        if root.childNode(withName: "htDejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnacleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnacleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDejBees(on root: SCNNode) {
        if root.childNode(withName: "htDejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnacleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDejDew(on root: SCNNode) {
        if root.childNode(withName: "htDejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnacleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDejGrass(on root: SCNNode) {
        if root.childNode(withName: "htDejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnacleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnacleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDejStone(on root: SCNNode) {
        if root.childNode(withName: "htDejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnacleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDejSoil(on root: SCNNode) {
        if root.childNode(withName: "htDejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnacleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDejCloth(on root: SCNNode) {
        if root.childNode(withName: "htDejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnacleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDejBase(on root: SCNNode) {
        if root.childNode(withName: "htDejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnacleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDejShadow(on root: SCNNode) {
        if root.childNode(withName: "htDejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDejShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnacleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnacleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
