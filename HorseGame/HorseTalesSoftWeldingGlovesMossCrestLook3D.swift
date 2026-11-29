import SceneKit
import UIKit

/// Soft HT SoftWeldingGlovesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeldingGlovesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXTBlooms(on: root)
        addCXTStems(on: root)
        addCXTLeaves(on: root)
        addCXTBees(on: root)
        addCXTDew(on: root)
        addCXTGrass(on: root)
        addCXTButterfly(on: root)
        addCXTStone(on: root)
        addCXTSoil(on: root)
        addCXTCloth(on: root)
        addCXTBase(on: root)
        addCXTShadow(on: root)
        polishSoftWeldingGlovesMossCrestMaterials(on: root)
    }

    private static func addCXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeldingGlovesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXTStems(on root: SCNNode) {
        if root.childNode(withName: "htCXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeldingGlovesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeldingGlovesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXTBees(on root: SCNNode) {
        if root.childNode(withName: "htCXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeldingGlovesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXTDew(on root: SCNNode) {
        if root.childNode(withName: "htCXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeldingGlovesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeldingGlovesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeldingGlovesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXTStone(on root: SCNNode) {
        if root.childNode(withName: "htCXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeldingGlovesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeldingGlovesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeldingGlovesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXTBase(on root: SCNNode) {
        if root.childNode(withName: "htCXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeldingGlovesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWeldingGlovesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeldingGlovesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
