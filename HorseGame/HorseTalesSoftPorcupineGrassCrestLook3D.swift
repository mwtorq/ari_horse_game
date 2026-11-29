import SceneKit
import UIKit

/// Soft HT SoftPorcupineGrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPorcupineGrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXppBlooms(on: root)
        addXppStems(on: root)
        addXppLeaves(on: root)
        addXppBees(on: root)
        addXppDew(on: root)
        addXppGrass(on: root)
        addXppButterfly(on: root)
        addXppStone(on: root)
        addXppSoil(on: root)
        addXppCloth(on: root)
        addXppBase(on: root)
        addXppShadow(on: root)
        polishSoftPorcupineGrassCrestMaterials(on: root)
    }

    private static func addXppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPorcupineGrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXppStems(on root: SCNNode) {
        if root.childNode(withName: "htXppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPorcupineGrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPorcupineGrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXppBees(on root: SCNNode) {
        if root.childNode(withName: "htXppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPorcupineGrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXppDew(on root: SCNNode) {
        if root.childNode(withName: "htXppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPorcupineGrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXppGrass(on root: SCNNode) {
        if root.childNode(withName: "htXppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPorcupineGrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPorcupineGrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXppStone(on root: SCNNode) {
        if root.childNode(withName: "htXppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPorcupineGrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXppSoil(on root: SCNNode) {
        if root.childNode(withName: "htXppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorcupineGrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXppCloth(on root: SCNNode) {
        if root.childNode(withName: "htXppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorcupineGrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXppBase(on root: SCNNode) {
        if root.childNode(withName: "htXppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorcupineGrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXppShadow(on root: SCNNode) {
        if root.childNode(withName: "htXppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXppShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPorcupineGrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPorcupineGrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
