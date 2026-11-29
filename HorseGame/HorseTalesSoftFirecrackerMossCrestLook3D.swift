import SceneKit
import UIKit

/// Soft HT SoftFirecrackerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirecrackerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNneBlooms(on: root)
        addNneStems(on: root)
        addNneLeaves(on: root)
        addNneBees(on: root)
        addNneDew(on: root)
        addNneGrass(on: root)
        addNneButterfly(on: root)
        addNneStone(on: root)
        addNneSoil(on: root)
        addNneCloth(on: root)
        addNneBase(on: root)
        addNneShadow(on: root)
        polishSoftFirecrackerMossCrestMaterials(on: root)
    }

    private static func addNneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirecrackerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNneStems(on root: SCNNode) {
        if root.childNode(withName: "htNneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirecrackerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirecrackerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNneBees(on root: SCNNode) {
        if root.childNode(withName: "htNneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirecrackerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNneDew(on root: SCNNode) {
        if root.childNode(withName: "htNneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirecrackerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNneGrass(on root: SCNNode) {
        if root.childNode(withName: "htNneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirecrackerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirecrackerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNneStone(on root: SCNNode) {
        if root.childNode(withName: "htNneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirecrackerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNneSoil(on root: SCNNode) {
        if root.childNode(withName: "htNneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirecrackerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNneCloth(on root: SCNNode) {
        if root.childNode(withName: "htNneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirecrackerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNneBase(on root: SCNNode) {
        if root.childNode(withName: "htNneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirecrackerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNneShadow(on root: SCNNode) {
        if root.childNode(withName: "htNneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNneShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirecrackerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirecrackerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
