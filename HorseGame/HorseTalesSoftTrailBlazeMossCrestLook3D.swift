import SceneKit
import UIKit

/// Soft HT SoftTrailBlazeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailBlazeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEkoBlooms(on: root)
        addEkoStems(on: root)
        addEkoLeaves(on: root)
        addEkoBees(on: root)
        addEkoDew(on: root)
        addEkoGrass(on: root)
        addEkoButterfly(on: root)
        addEkoStone(on: root)
        addEkoSoil(on: root)
        addEkoCloth(on: root)
        addEkoBase(on: root)
        addEkoShadow(on: root)
        polishSoftTrailBlazeMossCrestMaterials(on: root)
    }

    private static func addEkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailBlazeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkoStems(on root: SCNNode) {
        if root.childNode(withName: "htEkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailBlazeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailBlazeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEkoBees(on root: SCNNode) {
        if root.childNode(withName: "htEkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailBlazeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkoDew(on root: SCNNode) {
        if root.childNode(withName: "htEkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailBlazeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htEkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailBlazeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailBlazeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEkoStone(on root: SCNNode) {
        if root.childNode(withName: "htEkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailBlazeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htEkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailBlazeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htEkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailBlazeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkoBase(on root: SCNNode) {
        if root.childNode(withName: "htEkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailBlazeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htEkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEkoShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailBlazeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailBlazeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
