import SceneKit
import UIKit

/// Soft HT SoftSportsMedBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSportsMedBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBSBlooms(on: root)
        addFBSStems(on: root)
        addFBSLeaves(on: root)
        addFBSBees(on: root)
        addFBSDew(on: root)
        addFBSGrass(on: root)
        addFBSButterfly(on: root)
        addFBSStone(on: root)
        addFBSSoil(on: root)
        addFBSCloth(on: root)
        addFBSBase(on: root)
        addFBSShadow(on: root)
        polishSoftSportsMedBootMossCrestMaterials(on: root)
    }

    private static func addFBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSportsMedBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBSStems(on root: SCNNode) {
        if root.childNode(withName: "htFBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSportsMedBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSportsMedBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBSBees(on root: SCNNode) {
        if root.childNode(withName: "htFBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSportsMedBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBSDew(on root: SCNNode) {
        if root.childNode(withName: "htFBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSportsMedBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSportsMedBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSportsMedBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBSStone(on root: SCNNode) {
        if root.childNode(withName: "htFBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSportsMedBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSportsMedBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSportsMedBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBSBase(on root: SCNNode) {
        if root.childNode(withName: "htFBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSportsMedBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSportsMedBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSportsMedBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
