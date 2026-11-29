import SceneKit
import UIKit

/// Soft HT SoftWhitePepperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhitePepperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWppBlooms(on: root)
        addWppStems(on: root)
        addWppLeaves(on: root)
        addWppBees(on: root)
        addWppDew(on: root)
        addWppGrass(on: root)
        addWppButterfly(on: root)
        addWppStone(on: root)
        addWppSoil(on: root)
        addWppCloth(on: root)
        addWppBase(on: root)
        addWppShadow(on: root)
        polishSoftWhitePepperCrestMaterials(on: root)
    }

    private static func addWppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhitePepperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWppStems(on root: SCNNode) {
        if root.childNode(withName: "htWppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhitePepperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhitePepperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWppBees(on root: SCNNode) {
        if root.childNode(withName: "htWppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhitePepperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWppDew(on root: SCNNode) {
        if root.childNode(withName: "htWppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhitePepperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWppGrass(on root: SCNNode) {
        if root.childNode(withName: "htWppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhitePepperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhitePepperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWppStone(on root: SCNNode) {
        if root.childNode(withName: "htWppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhitePepperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWppSoil(on root: SCNNode) {
        if root.childNode(withName: "htWppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhitePepperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWppCloth(on root: SCNNode) {
        if root.childNode(withName: "htWppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhitePepperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWppBase(on root: SCNNode) {
        if root.childNode(withName: "htWppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhitePepperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWppShadow(on root: SCNNode) {
        if root.childNode(withName: "htWppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWppShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhitePepperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhitePepperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
