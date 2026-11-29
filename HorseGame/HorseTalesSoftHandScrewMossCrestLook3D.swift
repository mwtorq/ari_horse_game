import SceneKit
import UIKit

/// Soft HT SoftHandScrewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandScrewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUSBlooms(on: root)
        addCUSStems(on: root)
        addCUSLeaves(on: root)
        addCUSBees(on: root)
        addCUSDew(on: root)
        addCUSGrass(on: root)
        addCUSButterfly(on: root)
        addCUSStone(on: root)
        addCUSSoil(on: root)
        addCUSCloth(on: root)
        addCUSBase(on: root)
        addCUSShadow(on: root)
        polishSoftHandScrewMossCrestMaterials(on: root)
    }

    private static func addCUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandScrewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUSStems(on root: SCNNode) {
        if root.childNode(withName: "htCUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandScrewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandScrewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUSBees(on root: SCNNode) {
        if root.childNode(withName: "htCUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandScrewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUSDew(on root: SCNNode) {
        if root.childNode(withName: "htCUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandScrewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandScrewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandScrewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUSStone(on root: SCNNode) {
        if root.childNode(withName: "htCUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandScrewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHandScrewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHandScrewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUSBase(on root: SCNNode) {
        if root.childNode(withName: "htCUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHandScrewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHandScrewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandScrewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
