import SceneKit
import UIKit

/// Soft HT SoftStarPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQMBlooms(on: root)
        addJQMStems(on: root)
        addJQMLeaves(on: root)
        addJQMBees(on: root)
        addJQMDew(on: root)
        addJQMGrass(on: root)
        addJQMButterfly(on: root)
        addJQMStone(on: root)
        addJQMSoil(on: root)
        addJQMCloth(on: root)
        addJQMBase(on: root)
        addJQMShadow(on: root)
        polishSoftStarPegBarnMossCrestMaterials(on: root)
    }

    private static func addJQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQMStems(on root: SCNNode) {
        if root.childNode(withName: "htJQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQMBees(on root: SCNNode) {
        if root.childNode(withName: "htJQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQMDew(on root: SCNNode) {
        if root.childNode(withName: "htJQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQMStone(on root: SCNNode) {
        if root.childNode(withName: "htJQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQMBase(on root: SCNNode) {
        if root.childNode(withName: "htJQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
