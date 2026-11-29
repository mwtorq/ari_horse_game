import SceneKit
import UIKit

/// Soft HT SoftCoalHodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoalHodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMibBlooms(on: root)
        addMibStems(on: root)
        addMibLeaves(on: root)
        addMibBees(on: root)
        addMibDew(on: root)
        addMibGrass(on: root)
        addMibButterfly(on: root)
        addMibStone(on: root)
        addMibSoil(on: root)
        addMibCloth(on: root)
        addMibBase(on: root)
        addMibShadow(on: root)
        polishSoftCoalHodMossCrestMaterials(on: root)
    }

    private static func addMibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoalHodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMibStems(on root: SCNNode) {
        if root.childNode(withName: "htMibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoalHodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoalHodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMibBees(on root: SCNNode) {
        if root.childNode(withName: "htMibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoalHodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMibDew(on root: SCNNode) {
        if root.childNode(withName: "htMibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoalHodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMibGrass(on root: SCNNode) {
        if root.childNode(withName: "htMibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoalHodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoalHodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMibStone(on root: SCNNode) {
        if root.childNode(withName: "htMibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoalHodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMibSoil(on root: SCNNode) {
        if root.childNode(withName: "htMibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalHodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMibCloth(on root: SCNNode) {
        if root.childNode(withName: "htMibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalHodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMibBase(on root: SCNNode) {
        if root.childNode(withName: "htMibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalHodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMibShadow(on root: SCNNode) {
        if root.childNode(withName: "htMibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMibShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoalHodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoalHodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
