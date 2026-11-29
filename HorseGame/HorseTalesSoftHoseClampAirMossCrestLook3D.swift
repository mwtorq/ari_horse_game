import SceneKit
import UIKit

/// Soft HT SoftHoseClampAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseClampAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENSBlooms(on: root)
        addENSStems(on: root)
        addENSLeaves(on: root)
        addENSBees(on: root)
        addENSDew(on: root)
        addENSGrass(on: root)
        addENSButterfly(on: root)
        addENSStone(on: root)
        addENSSoil(on: root)
        addENSCloth(on: root)
        addENSBase(on: root)
        addENSShadow(on: root)
        polishSoftHoseClampAirMossCrestMaterials(on: root)
    }

    private static func addENSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseClampAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENSStems(on root: SCNNode) {
        if root.childNode(withName: "htENSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseClampAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseClampAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENSBees(on root: SCNNode) {
        if root.childNode(withName: "htENSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseClampAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENSDew(on root: SCNNode) {
        if root.childNode(withName: "htENSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseClampAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENSGrass(on root: SCNNode) {
        if root.childNode(withName: "htENSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseClampAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseClampAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENSStone(on root: SCNNode) {
        if root.childNode(withName: "htENSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseClampAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENSSoil(on root: SCNNode) {
        if root.childNode(withName: "htENSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseClampAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENSCloth(on root: SCNNode) {
        if root.childNode(withName: "htENSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseClampAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENSBase(on root: SCNNode) {
        if root.childNode(withName: "htENSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseClampAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENSShadow(on root: SCNNode) {
        if root.childNode(withName: "htENSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoseClampAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseClampAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
