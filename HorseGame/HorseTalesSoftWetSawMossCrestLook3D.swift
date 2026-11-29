import SceneKit
import UIKit

/// Soft HT SoftWetSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWetSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGSBlooms(on: root)
        addDGSStems(on: root)
        addDGSLeaves(on: root)
        addDGSBees(on: root)
        addDGSDew(on: root)
        addDGSGrass(on: root)
        addDGSButterfly(on: root)
        addDGSStone(on: root)
        addDGSSoil(on: root)
        addDGSCloth(on: root)
        addDGSBase(on: root)
        addDGSShadow(on: root)
        polishSoftWetSawMossCrestMaterials(on: root)
    }

    private static func addDGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWetSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGSStems(on root: SCNNode) {
        if root.childNode(withName: "htDGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWetSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWetSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGSBees(on root: SCNNode) {
        if root.childNode(withName: "htDGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWetSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGSDew(on root: SCNNode) {
        if root.childNode(withName: "htDGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWetSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWetSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWetSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGSStone(on root: SCNNode) {
        if root.childNode(withName: "htDGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWetSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWetSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWetSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGSBase(on root: SCNNode) {
        if root.childNode(withName: "htDGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWetSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWetSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWetSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
