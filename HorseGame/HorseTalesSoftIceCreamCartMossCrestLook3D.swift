import SceneKit
import UIKit

/// Soft HT SoftIceCreamCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceCreamCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXhuBlooms(on: root)
        addXhuStems(on: root)
        addXhuLeaves(on: root)
        addXhuBees(on: root)
        addXhuDew(on: root)
        addXhuGrass(on: root)
        addXhuButterfly(on: root)
        addXhuStone(on: root)
        addXhuSoil(on: root)
        addXhuCloth(on: root)
        addXhuBase(on: root)
        addXhuShadow(on: root)
        polishSoftIceCreamCartMossCrestMaterials(on: root)
    }

    private static func addXhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceCreamCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXhuStems(on root: SCNNode) {
        if root.childNode(withName: "htXhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceCreamCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceCreamCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXhuBees(on root: SCNNode) {
        if root.childNode(withName: "htXhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceCreamCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXhuDew(on root: SCNNode) {
        if root.childNode(withName: "htXhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceCreamCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htXhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceCreamCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceCreamCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXhuStone(on root: SCNNode) {
        if root.childNode(withName: "htXhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceCreamCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htXhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceCreamCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htXhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceCreamCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXhuBase(on root: SCNNode) {
        if root.childNode(withName: "htXhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceCreamCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htXhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXhuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIceCreamCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceCreamCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
