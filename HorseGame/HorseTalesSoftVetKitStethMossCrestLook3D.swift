import SceneKit
import UIKit

/// Soft HT SoftVetKitStethMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitStethMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLIBlooms(on: root)
        addHLIStems(on: root)
        addHLILeaves(on: root)
        addHLIBees(on: root)
        addHLIDew(on: root)
        addHLIGrass(on: root)
        addHLIButterfly(on: root)
        addHLIStone(on: root)
        addHLISoil(on: root)
        addHLICloth(on: root)
        addHLIBase(on: root)
        addHLIShadow(on: root)
        polishSoftVetKitStethMossCrestMaterials(on: root)
    }

    private static func addHLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitStethMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLIStems(on root: SCNNode) {
        if root.childNode(withName: "htHLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitStethMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitStethMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLIBees(on root: SCNNode) {
        if root.childNode(withName: "htHLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitStethMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLIDew(on root: SCNNode) {
        if root.childNode(withName: "htHLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitStethMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitStethMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitStethMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLIStone(on root: SCNNode) {
        if root.childNode(withName: "htHLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitStethMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLISoil(on root: SCNNode) {
        if root.childNode(withName: "htHLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitStethMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLICloth(on root: SCNNode) {
        if root.childNode(withName: "htHLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitStethMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLIBase(on root: SCNNode) {
        if root.childNode(withName: "htHLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitStethMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVetKitStethMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitStethMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
