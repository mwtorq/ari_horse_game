import SceneKit
import UIKit

/// Soft HT SoftSandDropseedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandDropseedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZppBlooms(on: root)
        addZppStems(on: root)
        addZppLeaves(on: root)
        addZppBees(on: root)
        addZppDew(on: root)
        addZppGrass(on: root)
        addZppButterfly(on: root)
        addZppStone(on: root)
        addZppSoil(on: root)
        addZppCloth(on: root)
        addZppBase(on: root)
        addZppShadow(on: root)
        polishSoftSandDropseedCrestMaterials(on: root)
    }

    private static func addZppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandDropseedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZppStems(on root: SCNNode) {
        if root.childNode(withName: "htZppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandDropseedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandDropseedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZppBees(on root: SCNNode) {
        if root.childNode(withName: "htZppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandDropseedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZppDew(on root: SCNNode) {
        if root.childNode(withName: "htZppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandDropseedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZppGrass(on root: SCNNode) {
        if root.childNode(withName: "htZppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandDropseedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandDropseedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZppStone(on root: SCNNode) {
        if root.childNode(withName: "htZppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandDropseedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZppSoil(on root: SCNNode) {
        if root.childNode(withName: "htZppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandDropseedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZppCloth(on root: SCNNode) {
        if root.childNode(withName: "htZppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandDropseedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZppBase(on root: SCNNode) {
        if root.childNode(withName: "htZppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandDropseedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZppShadow(on root: SCNNode) {
        if root.childNode(withName: "htZppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZppShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandDropseedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandDropseedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
