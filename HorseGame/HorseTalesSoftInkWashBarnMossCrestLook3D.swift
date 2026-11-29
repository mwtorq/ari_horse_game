import SceneKit
import UIKit

/// Soft HT SoftInkWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLSBlooms(on: root)
        addJLSStems(on: root)
        addJLSLeaves(on: root)
        addJLSBees(on: root)
        addJLSDew(on: root)
        addJLSGrass(on: root)
        addJLSButterfly(on: root)
        addJLSStone(on: root)
        addJLSSoil(on: root)
        addJLSCloth(on: root)
        addJLSBase(on: root)
        addJLSShadow(on: root)
        polishSoftInkWashBarnMossCrestMaterials(on: root)
    }

    private static func addJLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLSStems(on root: SCNNode) {
        if root.childNode(withName: "htJLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLSBees(on root: SCNNode) {
        if root.childNode(withName: "htJLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLSDew(on root: SCNNode) {
        if root.childNode(withName: "htJLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLSStone(on root: SCNNode) {
        if root.childNode(withName: "htJLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLSBase(on root: SCNNode) {
        if root.childNode(withName: "htJLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
