import SceneKit
import UIKit

/// Soft HT SoftSeasideArrowgrassCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeasideArrowgrassCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCppBlooms(on: root)
        addCppStems(on: root)
        addCppLeaves(on: root)
        addCppBees(on: root)
        addCppDew(on: root)
        addCppGrass(on: root)
        addCppButterfly(on: root)
        addCppStone(on: root)
        addCppSoil(on: root)
        addCppCloth(on: root)
        addCppBase(on: root)
        addCppShadow(on: root)
        polishSoftSeasideArrowgrassCrestMaterials(on: root)
    }

    private static func addCppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeasideArrowgrassCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCppStems(on root: SCNNode) {
        if root.childNode(withName: "htCppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeasideArrowgrassCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeasideArrowgrassCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCppBees(on root: SCNNode) {
        if root.childNode(withName: "htCppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeasideArrowgrassCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCppDew(on root: SCNNode) {
        if root.childNode(withName: "htCppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeasideArrowgrassCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCppGrass(on root: SCNNode) {
        if root.childNode(withName: "htCppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeasideArrowgrassCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeasideArrowgrassCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCppStone(on root: SCNNode) {
        if root.childNode(withName: "htCppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeasideArrowgrassCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCppSoil(on root: SCNNode) {
        if root.childNode(withName: "htCppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeasideArrowgrassCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCppCloth(on root: SCNNode) {
        if root.childNode(withName: "htCppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeasideArrowgrassCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCppBase(on root: SCNNode) {
        if root.childNode(withName: "htCppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeasideArrowgrassCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCppShadow(on root: SCNNode) {
        if root.childNode(withName: "htCppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCppShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSeasideArrowgrassCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeasideArrowgrassCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
