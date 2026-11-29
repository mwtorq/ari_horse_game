import SceneKit
import UIKit

/// Soft HT SoftSurfgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurfgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFppBlooms(on: root)
        addFppStems(on: root)
        addFppLeaves(on: root)
        addFppBees(on: root)
        addFppDew(on: root)
        addFppGrass(on: root)
        addFppButterfly(on: root)
        addFppStone(on: root)
        addFppSoil(on: root)
        addFppCloth(on: root)
        addFppBase(on: root)
        addFppShadow(on: root)
        polishSoftSurfgrassCrestMaterials(on: root)
    }

    private static func addFppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurfgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFppStems(on root: SCNNode) {
        if root.childNode(withName: "htFppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurfgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurfgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFppBees(on root: SCNNode) {
        if root.childNode(withName: "htFppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurfgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFppDew(on root: SCNNode) {
        if root.childNode(withName: "htFppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurfgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFppGrass(on root: SCNNode) {
        if root.childNode(withName: "htFppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurfgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurfgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFppStone(on root: SCNNode) {
        if root.childNode(withName: "htFppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurfgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFppSoil(on root: SCNNode) {
        if root.childNode(withName: "htFppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSurfgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFppCloth(on root: SCNNode) {
        if root.childNode(withName: "htFppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSurfgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFppBase(on root: SCNNode) {
        if root.childNode(withName: "htFppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSurfgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFppShadow(on root: SCNNode) {
        if root.childNode(withName: "htFppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFppShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSurfgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurfgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
