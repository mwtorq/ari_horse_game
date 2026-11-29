import SceneKit
import UIKit

/// Soft HT SoftDiplomaPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOABlooms(on: root)
        addJOAStems(on: root)
        addJOALeaves(on: root)
        addJOABees(on: root)
        addJOADew(on: root)
        addJOAGrass(on: root)
        addJOAButterfly(on: root)
        addJOAStone(on: root)
        addJOASoil(on: root)
        addJOACloth(on: root)
        addJOABase(on: root)
        addJOAShadow(on: root)
        polishSoftDiplomaPegBarnMossCrestMaterials(on: root)
    }

    private static func addJOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOAStems(on root: SCNNode) {
        if root.childNode(withName: "htJOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOABees(on root: SCNNode) {
        if root.childNode(withName: "htJOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOADew(on root: SCNNode) {
        if root.childNode(withName: "htJOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOAStone(on root: SCNNode) {
        if root.childNode(withName: "htJOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOASoil(on root: SCNNode) {
        if root.childNode(withName: "htJOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOACloth(on root: SCNNode) {
        if root.childNode(withName: "htJOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOABase(on root: SCNNode) {
        if root.childNode(withName: "htJOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
