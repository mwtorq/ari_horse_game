import SceneKit
import UIKit

/// Soft HT SoftPlaqueTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXWBlooms(on: root)
        addIXWStems(on: root)
        addIXWLeaves(on: root)
        addIXWBees(on: root)
        addIXWDew(on: root)
        addIXWGrass(on: root)
        addIXWButterfly(on: root)
        addIXWStone(on: root)
        addIXWSoil(on: root)
        addIXWCloth(on: root)
        addIXWBase(on: root)
        addIXWShadow(on: root)
        polishSoftPlaqueTagBarnMossCrestMaterials(on: root)
    }

    private static func addIXWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXWStems(on root: SCNNode) {
        if root.childNode(withName: "htIXWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXWBees(on root: SCNNode) {
        if root.childNode(withName: "htIXWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXWDew(on root: SCNNode) {
        if root.childNode(withName: "htIXWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXWGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXWStone(on root: SCNNode) {
        if root.childNode(withName: "htIXWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXWSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXWCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXWBase(on root: SCNNode) {
        if root.childNode(withName: "htIXWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXWShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPlaqueTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
