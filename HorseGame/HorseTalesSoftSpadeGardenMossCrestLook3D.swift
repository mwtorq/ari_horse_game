import SceneKit
import UIKit

/// Soft HT SoftSpadeGardenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpadeGardenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLIBlooms(on: root)
        addDLIStems(on: root)
        addDLILeaves(on: root)
        addDLIBees(on: root)
        addDLIDew(on: root)
        addDLIGrass(on: root)
        addDLIButterfly(on: root)
        addDLIStone(on: root)
        addDLISoil(on: root)
        addDLICloth(on: root)
        addDLIBase(on: root)
        addDLIShadow(on: root)
        polishSoftSpadeGardenMossCrestMaterials(on: root)
    }

    private static func addDLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpadeGardenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLIStems(on root: SCNNode) {
        if root.childNode(withName: "htDLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpadeGardenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpadeGardenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLIBees(on root: SCNNode) {
        if root.childNode(withName: "htDLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpadeGardenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLIDew(on root: SCNNode) {
        if root.childNode(withName: "htDLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpadeGardenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpadeGardenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpadeGardenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLIStone(on root: SCNNode) {
        if root.childNode(withName: "htDLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpadeGardenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLISoil(on root: SCNNode) {
        if root.childNode(withName: "htDLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpadeGardenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLICloth(on root: SCNNode) {
        if root.childNode(withName: "htDLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpadeGardenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLIBase(on root: SCNNode) {
        if root.childNode(withName: "htDLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpadeGardenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpadeGardenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpadeGardenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
