import SceneKit
import UIKit

/// Soft HT SoftLovegrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLovegrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQppBlooms(on: root)
        addQppStems(on: root)
        addQppLeaves(on: root)
        addQppBees(on: root)
        addQppDew(on: root)
        addQppGrass(on: root)
        addQppButterfly(on: root)
        addQppStone(on: root)
        addQppSoil(on: root)
        addQppCloth(on: root)
        addQppBase(on: root)
        addQppShadow(on: root)
        polishSoftLovegrassCrestMaterials(on: root)
    }

    private static func addQppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLovegrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQppStems(on root: SCNNode) {
        if root.childNode(withName: "htQppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLovegrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLovegrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQppBees(on root: SCNNode) {
        if root.childNode(withName: "htQppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLovegrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQppDew(on root: SCNNode) {
        if root.childNode(withName: "htQppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLovegrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQppGrass(on root: SCNNode) {
        if root.childNode(withName: "htQppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLovegrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLovegrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQppStone(on root: SCNNode) {
        if root.childNode(withName: "htQppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLovegrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQppSoil(on root: SCNNode) {
        if root.childNode(withName: "htQppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLovegrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQppCloth(on root: SCNNode) {
        if root.childNode(withName: "htQppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLovegrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQppBase(on root: SCNNode) {
        if root.childNode(withName: "htQppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLovegrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQppShadow(on root: SCNNode) {
        if root.childNode(withName: "htQppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQppShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLovegrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLovegrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
