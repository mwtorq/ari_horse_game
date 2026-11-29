import SceneKit
import UIKit

/// Soft HT SoftTubePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRSBlooms(on: root)
        addJRSStems(on: root)
        addJRSLeaves(on: root)
        addJRSBees(on: root)
        addJRSDew(on: root)
        addJRSGrass(on: root)
        addJRSButterfly(on: root)
        addJRSStone(on: root)
        addJRSSoil(on: root)
        addJRSCloth(on: root)
        addJRSBase(on: root)
        addJRSShadow(on: root)
        polishSoftTubePegBarnMossCrestMaterials(on: root)
    }

    private static func addJRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRSStems(on root: SCNNode) {
        if root.childNode(withName: "htJRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRSBees(on root: SCNNode) {
        if root.childNode(withName: "htJRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRSDew(on root: SCNNode) {
        if root.childNode(withName: "htJRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRSStone(on root: SCNNode) {
        if root.childNode(withName: "htJRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRSBase(on root: SCNNode) {
        if root.childNode(withName: "htJRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTubePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
