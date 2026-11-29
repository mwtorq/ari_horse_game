import SceneKit
import UIKit

/// Soft HT SoftBogClubCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBogClubCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRaoBlooms(on: root)
        addRaoStems(on: root)
        addRaoLeaves(on: root)
        addRaoBees(on: root)
        addRaoDew(on: root)
        addRaoGrass(on: root)
        addRaoButterfly(on: root)
        addRaoStone(on: root)
        addRaoSoil(on: root)
        addRaoCloth(on: root)
        addRaoBase(on: root)
        addRaoShadow(on: root)
        polishSoftBogClubCrestMaterials(on: root)
    }

    private static func addRaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBogClubCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRaoStems(on root: SCNNode) {
        if root.childNode(withName: "htRaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBogClubCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBogClubCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRaoBees(on root: SCNNode) {
        if root.childNode(withName: "htRaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBogClubCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRaoDew(on root: SCNNode) {
        if root.childNode(withName: "htRaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBogClubCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htRaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBogClubCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBogClubCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRaoStone(on root: SCNNode) {
        if root.childNode(withName: "htRaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBogClubCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htRaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogClubCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htRaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogClubCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRaoBase(on root: SCNNode) {
        if root.childNode(withName: "htRaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogClubCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htRaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaoShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBogClubCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBogClubCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
