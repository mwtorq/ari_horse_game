import SceneKit
import UIKit

/// Soft HT SoftDiplomaMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOKBlooms(on: root)
        addJOKStems(on: root)
        addJOKLeaves(on: root)
        addJOKBees(on: root)
        addJOKDew(on: root)
        addJOKGrass(on: root)
        addJOKButterfly(on: root)
        addJOKStone(on: root)
        addJOKSoil(on: root)
        addJOKCloth(on: root)
        addJOKBase(on: root)
        addJOKShadow(on: root)
        polishSoftDiplomaMountBarnMossCrestMaterials(on: root)
    }

    private static func addJOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOKStems(on root: SCNNode) {
        if root.childNode(withName: "htJOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOKBees(on root: SCNNode) {
        if root.childNode(withName: "htJOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOKDew(on root: SCNNode) {
        if root.childNode(withName: "htJOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOKStone(on root: SCNNode) {
        if root.childNode(withName: "htJOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOKBase(on root: SCNNode) {
        if root.childNode(withName: "htJOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDiplomaMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
