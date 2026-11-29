import SceneKit
import UIKit

/// Soft HT SoftDiplomaPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOOBlooms(on: root)
        addJOOStems(on: root)
        addJOOLeaves(on: root)
        addJOOBees(on: root)
        addJOODew(on: root)
        addJOOGrass(on: root)
        addJOOButterfly(on: root)
        addJOOStone(on: root)
        addJOOSoil(on: root)
        addJOOCloth(on: root)
        addJOOBase(on: root)
        addJOOShadow(on: root)
        polishSoftDiplomaPinBarnMossCrestMaterials(on: root)
    }

    private static func addJOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOOStems(on root: SCNNode) {
        if root.childNode(withName: "htJOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOOBees(on root: SCNNode) {
        if root.childNode(withName: "htJOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOODew(on root: SCNNode) {
        if root.childNode(withName: "htJOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOOStone(on root: SCNNode) {
        if root.childNode(withName: "htJOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOOBase(on root: SCNNode) {
        if root.childNode(withName: "htJOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDiplomaPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
