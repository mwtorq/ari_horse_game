import SceneKit
import UIKit

/// Soft HT SoftLeafMoldPileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafMoldPileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOSBlooms(on: root)
        addDOSStems(on: root)
        addDOSLeaves(on: root)
        addDOSBees(on: root)
        addDOSDew(on: root)
        addDOSGrass(on: root)
        addDOSButterfly(on: root)
        addDOSStone(on: root)
        addDOSSoil(on: root)
        addDOSCloth(on: root)
        addDOSBase(on: root)
        addDOSShadow(on: root)
        polishSoftLeafMoldPileMossCrestMaterials(on: root)
    }

    private static func addDOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafMoldPileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOSStems(on root: SCNNode) {
        if root.childNode(withName: "htDOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafMoldPileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafMoldPileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOSBees(on root: SCNNode) {
        if root.childNode(withName: "htDOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafMoldPileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOSDew(on root: SCNNode) {
        if root.childNode(withName: "htDOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafMoldPileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafMoldPileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafMoldPileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOSStone(on root: SCNNode) {
        if root.childNode(withName: "htDOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafMoldPileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeafMoldPileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeafMoldPileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOSBase(on root: SCNNode) {
        if root.childNode(withName: "htDOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeafMoldPileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeafMoldPileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafMoldPileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
